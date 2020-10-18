From: "jcpetruzza" <jcpetruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune: rework plugin support
Date: Sun, 18 Oct 2020 15:38:01 +0000
Message-ID: <91792.c711232714@nixpkgs.nixlore.dev>
In-Reply-To: <91792@nixpkgs.nixlore.dev>
References: <91792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91792#issuecomment-711232714
X-GitHub-Login: jcpetruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eraserhd, I've updated the PR. Notable changes:

  - I tried to preserved backwards compatibility, so `kakoune-unwrapped` is still there, and `kakoune` can be overriden with either `{ plugins = [ foo ]; }` or `{ configure = { plugins = [ foo ]; }; }` as before.
  - No longer uses the hack of copying the binary, but now relies on `KAKOUNE_RUNTIME` (thanks for that, btw! :slightly_smiling_face:)
  - I "fixed" the issue with `:doc` not working with plugins you found. It seems `kak` doesn't like the doc files to be symlinks. It looks like a bug to me, but worked it around for now by copying the content of the files.

Let me know what you think?

@joefiorini If you are able to try the new version on macOS again, that'd be great!
