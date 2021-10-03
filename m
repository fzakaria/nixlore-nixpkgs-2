From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] borgbackup: Allow backup of data streams
Date: Sun, 03 Oct 2021 16:01:54 +0000
Message-ID: <94685.c932978970@nixpkgs.nixlore.dev>
In-Reply-To: <94685@nixpkgs.nixlore.dev>
References: <94685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94685#issuecomment-932978970
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on closer inspection and testing there's a lot that should be changed here:

 - the entire backup job should fail if the backup command fails
 - backupCommand should be path, not str
 - ideally `paths = [ "-" ]` would be implicit when setting `backupCommand`, and setting both would be an error
