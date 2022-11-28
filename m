From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: compatibility with bitstring 4
Date: Mon, 28 Nov 2022 05:40:57 +0000
Message-ID: <203403.c1328570119@nixpkgs.nixlore.dev>
In-Reply-To: <203403@nixpkgs.nixlore.dev>
References: <203403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203403#issuecomment-1328570119
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a technical level, I couldn't figure out how to pass environment variables `ESPSECURE_PY` and `ESPTOOL_PY` to the `pytest` commands, which means we would need to keep the `python` commands. It begins to diverge from upstream's testing process [here](https://github.com/espressif/esptool/blob/master/.github/workflows/test_esptool.yml#L22).

Philosophically, I think it's better to stick closer to upstream's testing process. If we want, we can also run:

```
esptool.py --help
espefuse.py --help
espsecure.py --help
```

like they do to check that the scripts run at all.

However, if you feel strongly about this, I'll keep the testing the way it is.
