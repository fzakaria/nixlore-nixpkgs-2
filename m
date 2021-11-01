From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbixWeb could not connect to a database
Date: Mon, 01 Nov 2021 22:23:32 +0000
Message-ID: <144104.c956749704@nixpkgs.nixlore.dev>
In-Reply-To: <144104@nixpkgs.nixlore.dev>
References: <144104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144104#issuecomment-956749704
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh... I reviewed the code:

`$DB['PASSWORD'] = ${if cfg.database.passwordFile != null then "file_get_contents('${cfg.database.passwordFile}')" else "''"};`

You mean that you put a newline in your password file? Just remove the newline in the password file.
