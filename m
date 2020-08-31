From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Mon, 31 Aug 2020 14:44:01 +0000
Message-ID: <96697.c683824040@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-683824040
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rnhmjoj and thanks for your comment,

1. and 2. this part could be improved, we don't need to link fonts.dir if we are going to delete it in the next line
The reason why we don't use the `fonts.dir` and `fonts.scale` provided by font packages is because they might not provide it, and thus it is safer to recreate them after we collect them all in the same directory
3. You are also right about this, I'm not sure if avoiding bit-mapped fonts is intentional, I think that it would make more sense to collect all the fonts specified by the user (even if they are bit-mapped)

 I could add one more commit to fix those other issues, I'll start testing it
