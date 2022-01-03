From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bada-bib: init at 0.3.0
Date: Mon, 03 Jan 2022 07:07:09 +0000
Message-ID: <152447.c1003903533@nixpkgs.nixlore.dev>
In-Reply-To: <152447@nixpkgs.nixlore.dev>
References: <152447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152447#issuecomment-1003903533
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be an upstream bug but if `LC_ALL` is `ja_JP.UTF-8`, it crashes with the following message when overriding a file:

```
(badabib:906224): Gdk-ERROR **: 16:00:36.487: The program 'badabib' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadImplementation (server does not implement operation)'.
  (Details: serial 140683 error_code 17 request_code 20 (core protocol) minor_code 0)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

Steps to reproduce:

1. `LC_ALL=ja_JP.UTF-8 badabib`
2. Add an entry and `Save` a new file `New File.bib`.
   - BibTeX Key: aaa
   - Author: aaa
   - Title: aaa
3. Add another entry and hit `Save`.
   - BibTeX Key: bbb
   - Author bbb
   - Title: bbb
