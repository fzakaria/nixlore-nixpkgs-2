From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: syncthing: add support for untrusted folders
Date: Sun, 25 Dec 2022 19:46:52 +0000
Message-ID: <121286.c1364730256@nixpkgs.nixlore.dev>
In-Reply-To: <121286@nixpkgs.nixlore.dev>
References: <121286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121286#issuecomment-1364730256
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k3a I'm a sops-nix user myself, the PR https://github.com/NixOS/nixpkgs/pull/205653 already exposes `encryptionPasswordFiles` which can be used in combination with agenix or sops-nix or nixops keys management
as far as I know there isn't an interface that would allow us to reference a secret using the same syntax for all the tools above.

An example with sops-nix would be something like this:
```
   services.syncthing.folders = {
          myFolder = {
              path = "/var/lib/syncthing/bar";
              devices = [ "cloudserver" ];
              encryptionPasswordFiles = {
                cloudserver = config.sops.secrets.mypassword.path;
              };
            };
};
```
