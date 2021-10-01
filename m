From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Fri, 01 Oct 2021 01:42:43 +0000
Message-ID: <137870.c931827246@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-931827246
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the ofborg failure was with stage3 and it seems you added the file to the persistent list of stage 2.
I'm not sure why it's failing like this, since libiconv is in the `allowedRequisites` of stage3. I had to modify this part once, and for me just adding the missing derivation to allowed requisites fixed that particular error.
I should have some time to test this further tonight.
