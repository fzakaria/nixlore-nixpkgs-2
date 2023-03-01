From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner fails with "Could not find a part of the path '/proc/1/cgroup'"
Date: Wed, 01 Mar 2023 08:37:03 +0000
Message-ID: <191358.c1449568276@nixpkgs.nixlore.dev>
In-Reply-To: <191358@nixpkgs.nixlore.dev>
References: <191358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191358#issuecomment-1449568276
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since some time, overriding (hardening) options is possible through `services.github-runner.serviceOverrides`. Also note that you don't need any `lib.mkForce` there. That means, taking @gbtb's example, you could write the following:

```nix
{
  services.github-runner.serviceOverrides = {
     ProtectProc = "default";
     ProcSubset = null;
     User = "ghrunner";
   };
}
```

I'd expect that loosening the runner's hardening resolves your issue @grische. If not, feel free to reopen.
