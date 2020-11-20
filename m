From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes intermittently
Date: Fri, 20 Nov 2020 17:32:35 +0000
Message-ID: <98245.c731303138@nixpkgs.nixlore.dev>
In-Reply-To: <98245@nixpkgs.nixlore.dev>
References: <98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98245#issuecomment-731303138
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the same problem on `20.09`. In my case it also affects `element-desktop`, as well as `nm-applet`, `pasystray` and `syncthing-tray`. Strong temporal correlation as well.

```
Nov 20 17:38:49 somehost kernel: traps: .nm-applet-wrap[6674] trap int3 ip:7f5a5017f3f5 sp:7ffd5bba5e60 error:0 in libglib-2.0.so.0.6400.5[7f5a50145000+81000]
Nov 20 17:38:49 somehost kernel: traps: .pasystray-wrap[8649] trap int3 ip:7f32550473f5 sp:7ffe7f7428c0 error:0 in libglib-2.0.so.0.6400.5[7f325500d000+81000]
```

```
Nov 20 17:38:49 somehost .pasystray-wrap[8649]: GdkWindow 0x4400006 unexpectedly destroyed
Nov 20 17:38:49 somehost .pasystray-wrap[8649]: The program 'pasystray' received an X Window System error.
                                               This probably reflects a bug in the program.
                                               The error was 'BadWindow (invalid Window parameter)'.
                                                 (Details: serial 2420 error_code 3 request_code 61 (core protocol) minor_code 0)
                                                 (Note to programmers: normally, X errors are reported asynchronously;
                                                  that is, you will receive the error a while after causing it.
                                                  To debug your program, run it with the GDK_SYNCHRONIZE environment
                                                  variable to change this behavior. You can then get a meaningful
                                                  backtrace from your debugger if you break on the gdk_x_error() function.)
```

```
Nov 20 17:38:49 somehost .nm-applet-wrap[6674]: GdkWindow 0x4000002 unexpectedly destroyed
Nov 20 17:38:49 somehost .nm-applet-wrap[6674]: The program 'nm-applet' received an X Window System error.
                                               This probably reflects a bug in the program.
                                               The error was 'BadWindow (invalid Window parameter)'.
                                                 (Details: serial 12226 error_code 3 request_code 61 (core protocol) minor_code 0)
                                                 (Note to programmers: normally, X errors are reported asynchronously;
                                                  that is, you will receive the error a while after causing it.
                                                  To debug your program, run it with the GDK_SYNCHRONIZE environment
                                                  variable to change this behavior. You can then get a meaningful
                                                  backtrace from your debugger if you break on the gdk_x_error() function.)
```
