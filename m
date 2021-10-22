From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/Discourse: can't download PDF
Date: Fri, 22 Oct 2021 21:18:16 +0000
Message-ID: <142528.c949964983@nixpkgs.nixlore.dev>
In-Reply-To: <142528@nixpkgs.nixlore.dev>
References: <142528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142528#issuecomment-949964983
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My hunch is that it's both safer and cleaner to patch Discourse. If I follow the code correctly, I believe this is what would need to be changed to just return `/run/discourse/public`: https://github.com/discourse/discourse/blob/a6de4a5ce98cc4b2d39999f1e17073ee2a8cb95f/lib/file_store/local_store.rb#L91. There is already a `uploads/short-url` match in place in the nginx config, so nothing more should be necessary.
