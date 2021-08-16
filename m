From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Mon, 16 Aug 2021 19:14:37 +0000
Message-ID: <128154.c899754970@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-899754970
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Almost!

There is a missing step to pass `gixy` validation (and accessorily to make the `nginx` configuration do what it says):

Take `location ~ ^/api/(config|broadcast).*$` for example: `add_header` rules have been added under it.
[**This voids headers that were defined in the outer scope!**](https://github.com/yandex/gixy/blob/master/docs/en/plugins/addheaderredefinition.md)
Thus, you need to also `add_header` for the ones you want to see for this location.
i.e.
  * Outermost `add_header` rules will only apply to locations that do not have a `add_header`;
  * Every location that has a `add_header` need to also duplicate the parent scope `add_header` rules.
