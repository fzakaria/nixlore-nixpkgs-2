From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: Improve socket handling
Date: Wed, 06 Oct 2021 10:49:05 +0000
Message-ID: <140668.c935957388@nixpkgs.nixlore.dev>
In-Reply-To: <140668@nixpkgs.nixlore.dev>
References: <140668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140668#issuecomment-935957388
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is now tested on a production server

Do test cases exist for the current switch behavior? Will you add new test cases?

This is code is terrifying because of its importance.

The tests should also include a test case that shows that socket activation still works when the socket is unchanged.

You could write a simple echo server that waits for certain file paths to appear at times where the test script needs to control the order of certain events. For example, I think you'll need it to wait before exiting the process on service shutdown.
