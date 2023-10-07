From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor pianoteq.
Date: Sat, 07 Oct 2023 16:54:53 +0000
Message-ID: <256927.c1751769054@nixpkgs.nixlore.dev>
In-Reply-To: <256927@nixpkgs.nixlore.dev>
References: <256927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256927#issuecomment-1751769054
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think there is another problem to point out here: 
If something goes wrong with the credentials, for whatever authentication reason, then it's possible for your entire configuration to stop building. 
There are some different use cases to keep in mind too.

1. Downloading and installing on the same computer. This is likely the most common usage, and in this case, the secrets will only need to be on one machine.
2. Downloading and installing on different computers. This might happen to someone who, say, uses a raspberry pi to use pianoteq, but wants to install it from their laptop. 

In case number 2, I think it makes sense to only have the secrets available in the build phase and not the installation phase. I.E. not storing the secrets in the nix store.
