From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-qldb-shell: init at 2.0.0
Date: Tue, 15 Feb 2022 01:20:04 +0000
Message-ID: <149726.c1039749094@nixpkgs.nixlore.dev>
In-Reply-To: <149726@nixpkgs.nixlore.dev>
References: <149726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149726#issuecomment-1039749094
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones I have addressed your comments, however due to the usage of `testVersion` there are quite some more changes. I hope it is not too controversial changes. I did search through the usage and most of them used the package itself as an input which I didn't like that much, I saw one package used a let with self assignment. 

I went for the same approach but named it package in order to be able to inherit it and I think it makes sense as well. I also moved out the pname and version, since I now have a let anyways.

This is what felt nicest to me, but if it is not following the general style I could change to use the package as input instead and go back to `rec` for pname/version or perhaps even use it from the package input.
