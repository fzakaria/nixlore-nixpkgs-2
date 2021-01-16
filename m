From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:46:24 +0000
Message-ID: <108562.rc558780531@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558610520@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558610520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558780531
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-env.nix b/pkgs/development/interpreters/octave/build-env.nix
> @@ -0,0 +1,83 @@
> [...]
> +      done
> +
> +      # Re-write the octave-wide startup file (share/octave/site/m/startup/octaverc)
> +      # To point to the new local_list in $out
> +      addPkgLocalList $out ${octave}
> +
> +      wrapOctavePrograms "${stdenv.lib.concatStringsSep " " packages}"
> +     '' + postBuild;

This mirrors what [Python's `wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/b3616bd96400ce0252c241d76fcafb64389defc6/pkgs/development/interpreters/python/wrapper.nix#L46) and [Lua's `wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/b3616bd96400ce0252c241d76fcafb64389defc6/pkgs/development/interpreters/lua-5/wrapper.nix#L46) do. So, I just did what those did. 

Besides, this should just concatenate the strings together, so it shouldn't really change (other than the whitespace/newlines being a little messy in the final result that Nix will use). At least, that was my understanding of how this works.
