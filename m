From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Thu, 21 Oct 2021 12:03:40 +0000
Message-ID: <142368.c948544391@nixpkgs.nixlore.dev>
In-Reply-To: <142368@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#issuecomment-948544391
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a wx related build error here:
> 
> ```
> /build/source/src/freedv_interface.h:34:10: fatal error: reliable_text.h: No such file or directory
>    34 | #include "reliable_text.h"
>       |          ^~~~~~~~~~~~~~~~~
> compilation terminated.
> make[2]: *** [src/CMakeFiles/freedv.dir/build.make:412: src/CMakeFiles/freedv.dir/util.cpp.o] Error 1
> In file included from /build/source/src/hamlib.cpp:22:
> /build/source/src/hamlib.h: In constructor 'Hamlib::Hamlib()':
> /build/source/src/hamlib.h:38:14: warning: 'Hamlib::m_rig' will be initialized after [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wreorder�-Wreorder8;;�]
>    38 |         RIG *m_rig;
>       |              ^~~~~
> /build/source/src/hamlib.h:37:21: warning:   'rig_model_t Hamlib::m_rig_model' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wreorder�-Wreorder8;;�]
>    37 |         rig_model_t m_rig_model;
>       |                     ^~~~~~~~~~~
> /build/source/src/hamlib.cpp:40:1: warning:   when initialized here [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wreorder�-Wreorder8;;�]
>    40 | Hamlib::Hamlib() :
>       | ^~~~~~
> /build/source/src/topFrame.cpp: In constructor 'TopFrame::TopFrame(wxWindow*, wxWindowID, const wxString&, const wxPoint&, const wxSize&, long int)':
> /build/source/src/topFrame.cpp:235:71: warning: 'wxFont::wxFont(int, int, int, int, bool, const wxString&, wxFontEncoding)' is deprecated: use wxFONT{FAMILY,STYLE,WEIGHT}_XXX constants [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations�-Wdeprecated-declarations8;;�]
>   235 |     m_auiNbookCtrl->SetFont(wxFont(8, 70, 90, 90, false, wxEmptyString));
>       |                                                                       ^
> In file included from /nix/store/n09vjjxhmbwxmysgcjfrkjw9hv868al4-wxwidgets-3.1.4/include/wx-3.1/wx/font.h:638,
>                  from /nix/store/n09vjjxhmbwxmysgcjfrkjw9hv868al4-wxwidgets-3.1.4/include/wx-3.1/wx/window.h:23,
>                  from /nix/store/n09vjjxhmbwxmysgcjfrkjw9hv868al4-wxwidgets-3.1.4/include/wx-3.1/wx/sizer.h:16,
>                  from /nix/store/n09vjjxhmbwxmysgcjfrkjw9hv868al4-wxwidgets-3.1.4/include/wx-3.1/wx/wrapsizer.h:13,
>                  from /build/source/src/topFrame.cpp:22:
> /nix/store/n09vjjxhmbwxmysgcjfrkjw9hv868al4-wxwidgets-3.1.4/include/wx-3.1/wx/gtk/font.h:89:5: note: declared here
>    89 |     wxFont(int size,
>       |     ^~~~~~
> make[1]: *** [CMakeFiles/Makefile2:143: src/CMakeFiles/freedv.dir/all] Error 2
> make: *** [Makefile:156: all] Error 2
> builder for '/nix/store/9ikdyzma3lwzkfrkhjaig1plmmr3x0nn-freedv-1.6.1.drv' failed with exit code 2
> error: build of '/nix/store/9ikdyzma3lwzkfrkhjaig1plmmr3x0nn-freedv-1.6.1.drv' failed
> ```

`reliable_text.h` is provided by codec2 version 1.0.1. The error is unrelated to wx.
