From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord's disable breaking updates script breaks if settings.json is invalid
Date: Thu, 15 Dec 2022 01:43:52 +0000
Message-ID: <206106.c1352448709@nixpkgs.nixlore.dev>
In-Reply-To: <206106@nixpkgs.nixlore.dev>
References: <206106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206106#issuecomment-1352448709
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting that Discord doesn't launch at all.
This is a pretty simple fix though, 
```py
except JSONDecodeError:
    print("[Nix] settings.json is malformed, letting Discord fix itself")
```
Or something like that

(Now that I think about it, if the `settings.json` doesn't exist yet, the script could create it)
