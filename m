From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: 0.9.1 -> 0.9.2
Date: Sun, 27 Jun 2021 18:14:05 +0000
Message-ID: <128064.c869204656@nixpkgs.nixlore.dev>
In-Reply-To: <128064@nixpkgs.nixlore.dev>
References: <128064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128064#issuecomment-869204656
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue:
```
/build/kimageformats-5.81.0/src/imageformats/avif.cpp:360:40: error: 'avifImageMirror' {aka 'struct avifImageMirror'} has no member named 'axis'
  360 |         switch (m_decoder->image->imir.axis) {
      |
```

When looking at KImageFormat source code, it looks like this issue was already fixed upstream. ~~However, it seems like a compile variable (`AVIF_VERSION`) when compiling KImageFormat is not correctly set:
https://invent.kde.org/frameworks/kimageformats/-/blob/master/src/imageformats/avif.cpp#L368~~

~~On further thought. The KImageFormat version might currently be simply outdated. (Line numbers do not match up.)~~

Seems to have been fixed in v5.83.0-rc1 in commit: https://invent.kde.org/frameworks/kimageformats/-/commit/bf3f94da766d66a0470ab744dbe1ced4697b572d

The current version of KImageFormat in nixpkgs seems to be (at the time of writing) 5.81.
