From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: `tls.loader` add acme support, add secrets option
Date: Tue, 09 May 2023 11:07:49 +0000
Message-ID: <230120.c1539971849@nixpkgs.nixlore.dev>
In-Reply-To: <230120@nixpkgs.nixlore.dev>
References: <230120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230120#issuecomment-1539971849
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'll try to add secrets handling. Do you know a module where this kind of secret handling via environment variables is done already?
I also looked into integration of `security.acme`. Currently, other modules use this only for web applications as an integration with Nginx. A integration here could only add key and certificate file paths provided by lego to the certificates option. There would be still manual configuration of the acme module required.
Since the configuration syntax of Maddy is not always compatible with NixOS, I'm not sure if I want to expose further options through `maddy.tls.acme.*`. Also to make this PR not too complicated. Do you think this is mandatory?
