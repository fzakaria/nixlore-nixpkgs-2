From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbixWeb could not connect to a database
Date: Tue, 02 Nov 2021 11:03:32 +0000
Message-ID: <144104.c957335728@nixpkgs.nixlore.dev>
In-Reply-To: <144104@nixpkgs.nixlore.dev>
References: <144104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144104#issuecomment-957335728
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh... I reviewed the code:
> 
> `$DB['PASSWORD'] = ${if cfg.database.passwordFile != null then "file_get_contents('${cfg.database.passwordFile}')" else "''"};`
> 
> You mean that you put a newline in your password file? Just remove the newline in the password file.

Of course not. Newline is added by file_get_contents I assume. Why do we need such an obscure way of configuration? Why we can't just add a 'password' option instead of passwordFile?
