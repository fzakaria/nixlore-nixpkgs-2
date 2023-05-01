From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Mon, 01 May 2023 17:16:04 +0000
Message-ID: <227401.c1529971140@nixpkgs.nixlore.dev>
In-Reply-To: <227401@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#issuecomment-1529971140
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @e1mo for checking it. I simplified the types and assertion according to your recommendations. The assert message works if the `certificates` list is empty. If not both keyPath and certPath are specified, an evaluation error occurs
```
tls = {
  loader = "file";
  certificates = [
    {
      keyPath = "${certs.${domain}.key}";
      certPath = "${certs.${domain}.cert}";
    }
    {
      keyPath = "${certs.${domain}.key}";
    }
  ];
};
```
```
error: The option `services.maddy.tls.certificates."[definition 1-entry 2]".certPath' is used but not defined.
(use '--show-trace' to show detailed location information)
```
If this behavior is fine, I'm okay with it :)
