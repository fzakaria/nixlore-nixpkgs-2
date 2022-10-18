From: "pakaca" <pakaca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS greader API failing
Date: Tue, 18 Oct 2022 02:22:48 +0000
Message-ID: <196307.c1281729036@nixpkgs.nixlore.dev>
In-Reply-To: <196307@nixpkgs.nixlore.dev>
References: <196307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196307#issuecomment-1281729036
X-GitHub-Login: pakaca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! Other apps indeed succeed in connecting to the API after adding to nginx virtual host:

```
locations."~ ^.*?\.php(/.*)?$".extraConfig = ''
  set $path_info $fastcgi_path_info;
  fastcgi_param PATH_INFO $path_info;
'';
```
