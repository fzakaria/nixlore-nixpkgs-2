From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Sat, 13 May 2023 01:31:50 +0000
Message-ID: <210452.c1546485223@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546485223
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As aws-workspaces is a pre-built binary distributed by Amazon and it is built against Ubuntu 20.04, 'focal', we do not have too much control over what libraries it is built against. OpenSSL 3 might work, but I am skeptical since Ubuntu Focal is still shipping version 1.1. https://packages.ubuntu.com/source/focal/openssl

I imagine that Amazon will release a newer version compiled against Ubuntu 22.04 LTS ('jammy') in the future, which ships with OpenSSL 3. https://launchpad.net/ubuntu/jammy/+source/openssl 

Until then, there's not much we can do to switch it without possibly breaking things for users. 

Thanks for the EOL notice, I will keep an eye out for a newer release of WorkSpaces and update it if one ships from Amazon to a version built against 22.04.
