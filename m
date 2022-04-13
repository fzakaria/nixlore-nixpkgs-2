From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 5.9.6.2225 -> 5.10.0.2450
Date: Wed, 13 Apr 2022 14:30:18 +0000
Message-ID: <166085.c1098122698@nixpkgs.nixlore.dev>
In-Reply-To: <166085@nixpkgs.nixlore.dev>
References: <166085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1098122698
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too think we should not merge this.

On 13 April 2022 16:53:03 GMT+03:00, Maximilian Huber ***@***.***> wrote:
>Starting meetings from the browser don't work for me also and **I do not think that this is separate**. The issue is not #73532, but the problem is that passing meeting coordinates via calling `$ zoom-us 'zoommtg://zoom.us/join?action=join&confno=XXXXXXXXX'` is no longer working. This could previously be used to join calls. That mechanism is also used to bring SSO information from the browser to the application.
>
>In `~/.zoom/logs/zoom_stdout_stderr.log` I see the following:
>```
>[....]
>cmd line: zoommtg://zoom.us/join?action=join&confno=XXXXXXXXX
>Start subprocess: /nix/store/j4cj3a2dfw53cb3sdyisq1f4x2sjrd5z-zoom-5.10.0.2450/opt/zoom/zoom sucessfully,  process pid: 1369141 
>pactl: symbol lookup error: /nix/store/q29bwjibv9gi9n86203s38n0577w09sx-glibc-2.33-117/lib/libpthread.so.0: undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE
>                             Class      App      Lib Possible Culprit Flags
>                resip::Connection      648      648 
>                      resip::Data       36       36 
>                 resip::DnsResult     1080     1080 
>                   resip::Headers        1        1 
>          resip::MsgHeaderScanner       40       40 
>                resip::SipMessage     5208     5208 
>         resip::TransportSelector      864      864 
>                     resip::Tuple      128      128 
>              resip::UdpTransport     1144     1144 
>          resip::GenericIPAddress       28       28 
>
>zoom started.
>pactl: symbol lookup error: /nix/store/q29bwjibv9gi9n86203s38n0577w09sx-glibc-2.33-117/lib/libpthread.so.0: undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE
>pactl: symbol lookup error: /nix/store/q29bwjibv9gi9n86203s38n0577w09sx-glibc-2.33-117/lib/libpthread.so.0: undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE
>                                           Class             App             Lib  ClassPossible Culprit Flags 
>          App             Lib   Possible Culprit Flags 
>  resip:: Connection         648        648   
>              resip:: Connection         648        648   
>              resip:: Data         36         36   
>                resip:: Data         36         36   
>    resip:: DnsResult       1080       1080   
>                resip:: DnsResult       1080       1080   
>        resip:: Headers          1          1   
>                resip:: Headers  resip::       1MsgHeaderScanner         1      40  
>      40   
>                resip:: MsgHeaderScanner         40         40   
>  resip:: SipMessage       5208       5208   
>                resip:: SipMessageresip:: TransportSelector    5208       864    5208       864
>  
>                resip:: TransportSelector        864        864   
>            resip:: Tuple        128        128   
>                resip:: Tuple        128        128  resip::
>UdpTransport       1144       1144   
>                resip:: UdpTransport  resip::    1144GenericIPAddress      1144      28  
>      28   
> 
>       resip::GenericIPAddress       28       28 
>
>zoom started.
>zoom started.
>Client: Breakpad is using Single Client Mode! client fd = -1
>```
>
>In the UI I see no feedback.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1098078244
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
