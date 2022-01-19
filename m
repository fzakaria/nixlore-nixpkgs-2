From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Wed, 19 Jan 2022 11:57:32 +0000
Message-ID: <155517.rc787674054@nixpkgs.nixlore.dev>
In-Reply-To: <155517.rc787133637@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev> <155517.rc787133637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#discussion_r787674054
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

I was imagining that *instead* of `hostNames`. Are you saying you think most uses don't use `hostNames`, and are more like
```
myhost2 = {
   publicKeyFile = ./pubkeys/myhost2_ssh_host_dsa_key.pub;
};
```
or were you imagining `extraHostNames` in addition to `hostNames`. That seems kind of noisy to me. I think if I encountered that I would also be confused. "which field am I supposed to set?".

One option is to add `extraHostNames` and then mark `hostNames` as deprecated.
