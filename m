From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sickgear: 0.25.35 -> 0.25.40, patch & optional dependencies
Date: Sun, 11 Sep 2022 07:29:06 +0000
Message-ID: <187983.rc967775396@nixpkgs.nixlore.dev>
In-Reply-To: <187983.rc967687236@nixpkgs.nixlore.dev>
References: <187983@nixpkgs.nixlore.dev> <187983.rc967687236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187983#discussion_r967775396
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sickbeard/patches/override-python-version-check.patch b/pkgs/servers/sickbeard/patches/override-python-version-check.patch
> @@ -0,0 +1,28 @@
> [...]
> +             ((3, 9, 0), (3, 9, 2)), ((3, 9, 4), (3, 9, 13)),
> +             ((3, 10, 0), (3, 10, 5))]  # inclusive version ranges
> + if not any(list(map(lambda v: v[0] <= sys.version_info[:3] <= v[1], versions))) and not int(os.environ.get('PYT', 0)):
> +-    print('Python %s.%s.%s detected.' % sys.version_info[:3])
> +-    print('Sorry, SickGear requires a Python version %s' % ', '.join(map(
> +-        lambda r: '%s - %s' % tuple(map(lambda v: str(v).replace(',', '.')[1:-1], r)), versions)))
> +-    sys.exit(1)
> ++    print('Unsupported Python version: %s.%s.%s' % sys.version_info[:3])

Yeah I think that's right. Should I just remove the sys.exit(1) call, or the whole `if` block? I think it makes sense to keep in the versions array, because it might create merge conflicts down the road....
