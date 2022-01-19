From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Wed, 19 Jan 2022 02:20:01 +0000
Message-ID: <155517.rc787298376@nixpkgs.nixlore.dev>
In-Reply-To: <155517.rc787133637@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev> <155517.rc787133637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#discussion_r787298376
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -269,10 +267,10 @@ in
>        [ { assertion = cfg.forwardX11 -> cfg.setXAuthLocation;
>            message = "cannot enable X11 forwarding without setting XAuth location";
>          }
> -      ] ++ flip mapAttrsToList cfg.knownHosts (name: data: {
> -        assertion = (data.publicKey == null && data.publicKeyFile != null) ||
> -                    (data.publicKey != null && data.publicKeyFile == null);
> -        message = "knownHost ${name} must contain either a publicKey or publicKeyFile";

Ohhh... Now I see how it was being used. Hm.... now that I see that it doesn't seem as unreasonable to me.

 Maybe the way to do it is have `extraHostNames` instead of `hostNames`, and always include the module name in there. Anyways, I'm making the changes you suggested and we can keep discussing how is the best way to go about it.
 
 Or honestly even just changing this example:
 ```
myhost2 = {
   hostNames = [ "myhost2" ];
   publicKeyFile = ./pubkeys/myhost2_ssh_host_dsa_key.pub;
};
```
to
```
myhost2 = {
   publicKeyFile = ./pubkeys/myhost2_ssh_host_dsa_key.pub;
};
```
