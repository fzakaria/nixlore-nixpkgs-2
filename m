From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: syncthing: add support for untrusted folders
Date: Fri, 21 Oct 2022 08:53:28 +0000
Message-ID: <121286.c1286663252@nixpkgs.nixlore.dev>
In-Reply-To: <121286@nixpkgs.nixlore.dev>
References: <121286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121286#issuecomment-1286663252
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on this. The configuration of a folder on the untrusted node is already feasible with `folders.<folder>.type = "receiveencrypted";`

On the trusted side we need to add an option to set a password for each untrusted device of each untrusted folder, I propose to add an option `folders.<folder>.encryptionPasswordFiles` so that a folder will look like this:
```nix
 services.syncthing.folders.foo = {
   path = "/path/to/folder";
   devices = [ "laptop" "server" ];
   encryptionPasswordFiles = {
     server = "/path/to/passwordFile";
   };
 }
```
This mimics the syncthing UI where an untrusted devices is just a device with an additional password.

What do you think?
