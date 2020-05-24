From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 16:26:20 +0000
Message-ID: <88767.rc429652962@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429652962
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +  pname = "phosh";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "source.puri.sm";
> +    owner = "Librem5";
> +    repo = pname;
> +    rev = "v${version}";

I can't fetch this tag containing a `+` sign - it might be our `fetchFromGitLab` fetcher isn't escaping, where it should:
```
trying https://source.puri.sm/api/v4/projects/Librem5%2Ffeedbackd/repository/archive.tar.gz?sha=v0.0.0+git20200420
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```

(you might need to set the `sha256` to all-zeroes to reproduce this)
