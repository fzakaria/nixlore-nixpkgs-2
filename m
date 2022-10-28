From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: fix no/bad configuration error on darwin
Date: Fri, 28 Oct 2022 08:12:50 +0000
Message-ID: <186368.rc1007782330@nixpkgs.nixlore.dev>
In-Reply-To: <186368.rc1007664999@nixpkgs.nixlore.dev>
References: <186368@nixpkgs.nixlore.dev> <186368.rc1007664999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186368#discussion_r1007782330
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/recoll/fix-datadir.patch b/pkgs/applications/search/recoll/fix-datadir.patch
> @@ -0,0 +1,13 @@
> [...]
> +         "a subfolder of the installation directory. \n"
> +         "Please set the RECOLL_DATADIR environment variable to point to it\n"
> +         "(e.g. setx RECOLL_DATADIR \"C:/Program Files (X86)/Recoll/Share)\"\n";
> +-#elif defined(__APPLE__) && !defined(MACPORTS) && !defined(HOMEBREW)
> ++#elif defined(__APPLE__) && !defined(MACPORTS) && !defined(HOMEBREW) && !defined(NIXPKGS)
> +     uint32_t size = 0;
> +     _NSGetExecutablePath(nullptr, &size);
> +     char *path= (char*)malloc(size+1);

https://framagit.org/medoc92/recoll/-/merge_requests/10
