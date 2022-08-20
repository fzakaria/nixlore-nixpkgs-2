From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python310Packages.nbconvert: use mistune 2.x
Date: Sat, 20 Aug 2022 12:07:15 +0000
Message-ID: <187550.c1221302909@nixpkgs.nixlore.dev>
In-Reply-To: <187550@nixpkgs.nixlore.dev>
References: <187550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187550#issuecomment-1221302909
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ReDoS Checker](https://devina.io/redos-checker) detects the exponential behaviour in the vulnerable `ASTERISK_EMPHASIS` regex ``(\*{1,2})(?=[^\s*])((?:\\[\\*]|[^*])*(?:\\[\\!"#$%&'()*+,./:;<=>?@\[\]^`{}|_~-]|[^\s*]))\1``, and detects only polynomial behaviour in the replacement regex `(\*{1,2})(?=[^\s*])((?:(?:(?<!\\)(?:\\\\)*\*)|[^*])+)(?<!\\)\1`. [ReDoS Detector](https://redosdetector.com/) agrees [about the vulnerable regex](https://redosdetector.com/?pattern=%28%5C*%7B1%2C2%7D%29%28%3F%3D%5B%5E%5Cs*%5D%29%28%28%3F%3A%5C%5C%5B%5C%5C*%5D%7C%5B%5E*%5D%29*%28%3F%3A%5C%5C%5B%5C%5C%21%22%23%24%25%26%27%28%29*%2B%2C.%2F%3A%3B%3C%3D%3E%3F%40%5C%5B%5C%5D%5E%60%7B%7D%7C_%7E-%5D%7C%5B%5E%5Cs*%5D%29%29%5C1&unicode=false), but is also [unhappy](https://redosdetector.com/?pattern=%28%5C*%7B1%2C2%7D%29%28%3F%3D%5B%5E%5Cs*%5D%29%28%28%3F%3A%28%3F%3A%28%3F%3C%21%5C%5C%29%28%3F%3A%5C%5C%5C%5C%29*%5C*%29%7C%5B%5E*%5D%29%2B%29%28%3F%3C%21%5C%5C%29%5C1&unicode=false) about the replacement.

The `EMPHASIS` regex in 0.8.4, which was replaced by `ASTERISK_EMPHASIS` and `UNDERSCORE_EMPHASIS` in https://github.com/lepture/mistune/commit/ca1e7b506850f4e488823fc7338b49a8f9852718, is ``\b_[^\s_](?:(?<=\\)_)?_|\*[^\s*](?:(?<=\\)\*)?\*|\b_[^\s_][\s\S]*?[^\s_]_(?!_|[^\s\\!"#$%&'()*+,./:;<=>?@\[\]^`{}|_~-])\b|\*[^\s*"<\[][\s\S]*?[^\s*]\*``. ReDoS Checker detects only polynomial behaviour, and ReDoS Detector [believes](https://redosdetector.com/?pattern=%5Cb_%5B%5E%5Cs_%5D%28%3F%3A%28%3F%3C%3D%5C%5C%29_%29%3F_%7C%5C*%5B%5E%5Cs*%5D%28%3F%3A%28%3F%3C%3D%5C%5C%29%5C*%29%3F%5C*%7C%5Cb_%5B%5E%5Cs_%5D%5B%5Cs%5CS%5D*%3F%5B%5E%5Cs_%5D_%28%3F%21_%7C%5B%5E%5Cs%5C%5C%21%22%23%24%25%26%27%28%29*%2B%2C.%2F%3A%3B%3C%3D%3E%3F%40%5C%5B%5C%5D%5E%60%7B%7D%7C_%7E-%5D%29%5Cb%7C%5C*%5B%5E%5Cs*%22%3C%5C%5B%5D%5B%5Cs%5CS%5D*%3F%5B%5E%5Cs*%5D%5C*&unicode=false) that it is safe.

Obviously there are more regexes in mistune than just that one, but I'm not sure that mistune 0.8.4 is vulnerable.
