From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp: fix CVE-2020-29129
Date: Fri, 27 Nov 2020 22:21:38 +0000
Message-ID: <105157.rc531798206@nixpkgs.nixlore.dev>
In-Reply-To: <105157@nixpkgs.nixlore.dev>
References: <105157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105157#discussion_r531798206
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libslirp/CVE-2020-29129.patch b/pkgs/development/libraries/libslirp/CVE-2020-29129.patch
> @@ -0,0 +1,47 @@
> [...]
> ++        return; /* packet too short */
> ++    }
> ++
> +     ar_op = ntohs(ah->ar_op);
> +     switch (ar_op) {
> +     case ARPOP_REQUEST:
> +--
> +2.28.0

The patch file can be removed.
