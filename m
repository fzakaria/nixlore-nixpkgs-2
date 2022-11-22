From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock isn't added to `/etc/pam.d` by default
Date: Tue, 22 Nov 2022 08:52:32 +0000
Message-ID: <143365.c1323315312@nixpkgs.nixlore.dev>
In-Reply-To: <143365@nixpkgs.nixlore.dev>
References: <143365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143365#issuecomment-1323315312
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> security.pam.services.swaylock.text = ''
>     # Account management.
>     account required pam_unix.so
> 
>     # Authentication management.
>     auth sufficient pam_unix.so   likeauth try_first_pass
>     auth required pam_deny.so
> 
>     # Password management.
>     password sufficient pam_unix.so nullok sha512
> 
>     # Session management.
>     session required pam_env.so conffile=/etc/pam/environment readenv=0
>     session required pam_unix.so
>   '';

tysm mate this helped.
