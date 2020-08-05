From: "rtldg" <rtldg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: add option for notifiction email sender
Date: Wed, 05 Aug 2020 22:40:55 +0000
Message-ID: <91432.c669566544@nixpkgs.nixlore.dev>
In-Reply-To: <91432@nixpkgs.nixlore.dev>
References: <91432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91432#issuecomment-669566544
X-GitHub-Login: rtldg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option description breaks building the docbook.
```
...
building '/nix/store/vzp0b80cbdbpnq5cxaj6z6kh543d1s12-options-docbook.xml.drv'...
intermediate.xml:51743: parser error : Opening and ending tag mismatch: literal line 51743 and email
Acts as the value of <literal>email</email> in the emails' <literal>From: ... <e
                                           ^
intermediate.xml:51743: parser error : Opening and ending tag mismatch: email line 51743 and literal
ue of <literal>email</email> in the emails' <literal>From: ... <email></literal>
...
```
It should probably have `Acts as the value of <literal>email</literal> in the emails' <literal>From: ... &lt;email&gt;</literal> field.`
