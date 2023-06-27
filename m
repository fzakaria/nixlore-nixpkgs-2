From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Tue, 27 Jun 2023 10:09:06 +0000
Message-ID: <214063.rc1243491986@nixpkgs.nixlore.dev>
In-Reply-To: <214063.patch.30874bced705@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.patch.30874bced705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1243491986
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/anuko-time-tracker/default.nix b/pkgs/servers/web-apps/anuko-time-tracker/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # Fortunately the current version is defined in the 'APP_VERSION' constant in
> +  # /initialize.php so we use its value and set the rev to the commit sha of when the
> +  # constant was last updated.
> +  src = fetchFromGitHub {
> +    owner = "anuko";
> +    repo = "timetracker";
> +    rev = "43a19fcb51a21f6e3169084ac81308a6ef751e63";
> +    sha256 = "sha256-ZRF9FFbntYY01JflCXkYZyXfyu/x7LNdyOB94UkVFR0=";

```suggestion
    hash = "sha256-ZRF9FFbntYY01JflCXkYZyXfyu/x7LNdyOB94UkVFR0=";
```
quite small nitpick, that I missed, doesn't change functionality but it's preferred when having a self describing hash like `sha256-....` :see_no_evil:
