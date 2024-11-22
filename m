From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Fri, 22 Nov 2024 23:10:38 +0000
Message-ID: <90705.c2495071959@nixpkgs.nixlore.dev>
In-Reply-To: <90705@nixpkgs.nixlore.dev>
References: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705#issuecomment-2495071959
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FreeSerif contains the characters and seems to render them just fine. I added this to local.conf:
>
> ```
>   <alias binding="same">
>     <family>Zapf Dingbats</family>
>     <accept>
>       <family>FreeSerif</family>
>     </accept>
>   </alias>
> ```
This can be added to `fonts.fontconfig.localConf`. Also, the content needs a `<fontconfig>` surrounding it if there is more than one `<alias>`. [Example](https://gitlab.com/engmark/root/-/commit/6a86a107adc9c2939cbe81ca0c971c442baf8b07)
