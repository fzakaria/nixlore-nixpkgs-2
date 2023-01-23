From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynmea2: 1.18.0 -> 1.19.0
Date: Mon, 23 Jan 2023 10:14:25 +0000
Message-ID: <212105.c1400100799@nixpkgs.nixlore.dev>
In-Reply-To: <212105@nixpkgs.nixlore.dev>
References: <212105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212105#issuecomment-1400100799
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2023-01-22 17:08, Nick Cao ***@***.***> wrote:
> nitpick: commit message shoule be: `python3Packages.pynmea2: 1.18.0
> -> 1.19.0`

Is this really the case? Imho, `pythonPackages` seems like the most
generalized form.

Going down further this road, why should it be `python3Packages` and
not, e.g., `python310Packages`?  Next, this bump also covers Python 2,
to which, for surely good reasons, `pythonPackages` still points. If
one likes or must, `python{,2}Packages.pynmea2` builds as well.

```
NIXPKGS_ALLOW_INSECURE=1 nix-shell -I nixpkgs=$(pwd) -p pythonPackages.pynmea2 --run python
Python 2.7.18.6 (default, Jan  1 1980, 00:00:00)
[GCC 11.3.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import pynmea2
```

However, if you insist on changing it, I don't mind.
