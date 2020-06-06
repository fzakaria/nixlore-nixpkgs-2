From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumBeta and chromiumDev are broken on master, chromiumBeta broken on 20.03
Date: Sat, 06 Jun 2020 11:54:02 +0000
Message-ID: <89615.c640047613@nixpkgs.nixlore.dev>
In-Reply-To: <89615@nixpkgs.nixlore.dev>
References: <89615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89615#issuecomment-640047613
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli (also regarding https://github.com/NixOS/nixpkgs/commit/19e939d98e204c94561b95dc23803d58bde99ab9#commitcomment-39713551): AFAIK `sha256bin64` isn't even required anymore. Anyway, I reverted the last update (required so that the script recomputes the `sha256` hash) and re-run `update.sh` and it did generate the same `sha256bin64` hash as before.

I quickly tried to locate the `sha256bin64` source (I thought this was from the CSV file, but apparently not - seems like it's coming from the Debian mirror?) but I didn't find it anymore.

IIRC there are also a few Nixpkgs issues regarding `sha256bin64`.

**Edit:** It's the hash of the content of the URL produced by `getDebURL`, e.g.:
https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_83.0.4103.97-1_amd64.deb
**Edit2:** Oh, and of course it's still needed then (`google-chrome` source hash), but I though some issue mentioned that we don't need it anymore?
