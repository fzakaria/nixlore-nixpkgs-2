From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixopsUnstable broke after upgrade recently
Date: Tue, 05 Jul 2022 20:13:36 +0000
Message-ID: <139532.c1175457691@nixpkgs.nixlore.dev>
In-Reply-To: <139532@nixpkgs.nixlore.dev>
References: <139532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139532#issuecomment-1175457691
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create folder `~/test` and write file `~/test/nixops.nix`:
```
{
  network.storage.legacy = {
    databasefile = "~/.nixops/deployments.nixops";
  };
}
```
Running `nixops deploy -d test`:
```
resource ‘vm11-tech’ is obsolete
building all machine configurations...
this derivation will be built:
  /nix/store/kcmz6i31sf8lhnkfxywnchwbf0clq33c-nixops-machines.drv
building '/nix/store/kcmz6i31sf8lhnkfxywnchwbf0clq33c-nixops-machines.drv'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
labs> closures copied successfully
labs> deployment finished successfully
```
