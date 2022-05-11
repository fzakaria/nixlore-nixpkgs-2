From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Wed, 11 May 2022 15:13:33 +0000
Message-ID: <136998.c1123912560@nixpkgs.nixlore.dev>
In-Reply-To: <136998@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#issuecomment-1123912560
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ find trunk/ browser/ MyJDownloaderClient/ -name '*.jar' | wc -l 
76
```

still lots of room to hide malicious binaries. this is not "open source"

dependencies should be fetched from maven (or similar)

other binaries:

```
$ git ls-tree -r -t -l --full-name HEAD | sort -n -k 4 -r >large-files.txt
$ head -n 100 large-files.txt | cut -d$'\t' -f2 | grep -v -e 'zip$' -e 'png$' -e '\.js$' -e 'psd$' | head 
trunk/ressourcen/tools/linux/ffmpeg/x64/ffmpeg
trunk/ressourcen/tools/linux/ffmpeg/x64/ffprobe
trunk/ressourcen/tools/mac/ffmpeg_10.10+/libavcodec.58.dylib
trunk/ressourcen/tools/linux/ffmpeg/i386/ffmpeg
trunk/ressourcen/tools/linux/ffmpeg/i386/ffprobe
trunk/ressourcen/tools/Windows/ffmpeg/x64/avcodec-58.dll
trunk/ressourcen/tools/Windows/ffmpeg/i386/avcodec-58.dll
trunk/ressourcen/tools/mac/ffmpeg_10.5.x-/ffmpeg
trunk/ressourcen/tools/mac/ffmpeg_10.5.x-/ffprobe
trunk/ressourcen/tools/mac/ffmpeg_10.6+/ffmpeg
```

similar:

> [Linux-libre](https://en.wikipedia.org/wiki/Linux-libre) is a modified version of the Linux kernel that contains no binary blobs, obfuscated code, or code released under proprietary licenses.
