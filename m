From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bee and bee-clef systemd units contain unpatched paths
Date: Sat, 20 Feb 2021 13:07:44 +0000
Message-ID: <113697.c782646647@nixpkgs.nixlore.dev>
In-Reply-To: <113697@nixpkgs.nixlore.dev>
References: <113697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113697#issuecomment-782646647
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service you printed out is a `systemd` **system** level service, not a **user** level service.

This `.service` file contains several directives that entirely preclude it from being run the way you are trying to.

What you want to do cannot directly be done. You should write your own `.service` by modifying the existing to remove the offending directives (like `User`, `Group`, etc...)
