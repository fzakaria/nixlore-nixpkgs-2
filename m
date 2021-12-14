From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Tue, 14 Dec 2021 09:21:34 +0000
Message-ID: <141398.rc768460160@nixpkgs.nixlore.dev>
In-Reply-To: <141398.rc768204167@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev> <141398.rc768204167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#discussion_r768460160
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch b/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch
> @@ -0,0 +1,36 @@
> [...]
> ++        } else {
> ++            if (__asprintf (&new, "/etc/zoneinfo/%s", file) == -1)
> ++              goto ret_free_transitions;
> ++            file = new;
> ++        }
> ++      } else {
> ++        file = new;
> ++      }

pushed
