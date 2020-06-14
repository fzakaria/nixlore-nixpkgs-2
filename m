From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'wasm32-unknown' to known targets
Date: Sun, 14 Jun 2020 03:24:28 +0000
Message-ID: <90223.rc439787826@nixpkgs.nixlore.dev>
In-Reply-To: <90223.patch.e1b2f63721e2@nixpkgs.nixlore.dev>
References: <90223@nixpkgs.nixlore.dev> <90223.patch.e1b2f63721e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90223#discussion_r439787826
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -280,6 +280,7 @@ rec {
>      windows = { execFormat = pe;      families = { }; };
>      ghcjs   = { execFormat = unknown; families = { }; };
>      genode  = { execFormat = elf;     families = { }; };
> +    unknown = { execFormat = unknown; families = { }; };

I am a bit uncomfortable adding `unknown` as it's not actually an OS (`kernel` should be renamed `OS`). But yes there doesn't seem  to be many good options, maybe we could even temporarily call it `webghc`, just like the `ghcjs` up above. 

I would like to use to use `browser`, cause at the end of the day regardless of what sort of libc you get there is the externally implemented wasm interfaces that seem to be the moral equivalent of the syscalls---interfaces into the hosting system (OS) which is outsides the program's own control.
