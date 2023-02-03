From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlens: init at 6.4.5
Date: Fri, 03 Feb 2023 00:16:41 +0000
Message-ID: <209778.c1414540659@nixpkgs.nixlore.dev>
In-Reply-To: <209778@nixpkgs.nixlore.dev>
References: <209778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209778#issuecomment-1414540659
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, I tried it and had some issues (I suspect Wayland?) with the following error-message:

```
(open-lens:2): Gdk-ERROR **: 19:43:24.545: The program 'open-lens' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadAccess (attempt to access private resource denied)'.
  (Details: serial 251 error_code 10 request_code 130 (MIT-SHM) minor_code 1)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

With some help and context from #104412, #109466 I found a solution: `unshareIpc = false` inside `appimageTools.wrapType2`-block. Exporting `QT_X11_NO_MITSHM=1` before launching openlens from console didn't helped, unsharePid seems to be not necessary for me.
