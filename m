From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Sat, 05 Dec 2020 16:58:45 +0000
Message-ID: <100774.rc536822720@nixpkgs.nixlore.dev>
In-Reply-To: <100774.rc536405287@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev> <100774.rc536405287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#discussion_r536822720
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -638,6 +638,7 @@ self: super:
>        if (!isDarwin)
>        then {
>          outputs = [ "out" "dev" ];
> +        patches = [ ./dont-create-logdir.patch ];

@Atemu This should be explained in the code, not the commit message:

1. Understanding the new state of the code in isolation should be in code comments
2. Understanding the new state in relation to the old state should be in the commit message.

This cases falls into case 1, because someone can wonder what the patch is for at any point. Only answers to questions like "I understand the new and old way of doing things, but why is the new way better?" go in commit messages.
