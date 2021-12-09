From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 08:49:02 +0000
Message-ID: <149731.rc765555238@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765332781@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765332781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765555238
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +    parser.add_argument("--libs", nargs="*",
> +        help="Paths where libraries are searched for.")
> +    parser.add_argument("--runtimeDependencies", nargs="*",
> +        help="Paths whose 'lib' dir will be added unconditionally to the runtime path of executables.")
> +
> +    args = parser.parse_args()
> +    print("automatically fixing dependencies for ELF files")
> +    pprint.pprint(vars(args))

In the context of autoPatchelfHook it makes sense to keep this in a way or another. It allows to see what has been used in the end, wich is not obvious with all the addToSearchPath magic and other artifacts in hooks.
