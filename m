From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mne-python: 1.3.1 -> 1.5.1
Date: Sat, 11 Nov 2023 04:46:39 +0000
Message-ID: <258422.rc1390128205@nixpkgs.nixlore.dev>
In-Reply-To: <258422.patch.8bd8019f7f1f@nixpkgs.nixlore.dev>
References: <258422@nixpkgs.nixlore.dev> <258422.patch.8bd8019f7f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258422#discussion_r1390128205
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne-python/disable-pytest-cov.patch b/pkgs/development/python-modules/mne-python/disable-pytest-cov.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 8e7f70310..598d2368e 100644
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -40,7 +40,7 @@ ignore-decorators = [
> + ]
> + 
> + [tool.pytest.ini_options]
> +-addopts = """--durations=20 --doctest-modules -ra --cov-report= --tb=short \

since this is a single line change it might be more convenient to use `substituteInPlace` or `sed` (although I think this is fine).
