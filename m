From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Sun, 19 May 2024 08:44:55 +0000
Message-ID: <251706.c2119155279@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2119155279
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephen-kun

Sorry for the late reply, but reading through your post it seems that your main concern is with the instability of `id.def` right? In this repo, I dealt with it by doing:

```bash
sed -i -e "s|https://raw.githubusercontent.com/google/mozc/master|../../mozc|" remove_duplicate_ut_entries.rb
```

Which should solve the problem I think.

As for the jawiki thing, yeah you're right thanks for pointing it out. I'll probably make a repo to track it, just like I did with [`jp-zip-codes`](https://github.com/musjj/jp-zip-codes).

As for the ibus stuff, I'm not really sure since I never used it. But theoretically it should be possible to share the mozc package between it, by making the right overrides to the `bazelTargets`.
