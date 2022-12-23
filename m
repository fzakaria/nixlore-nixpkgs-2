From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop blocks UI with login screen
Date: Fri, 23 Dec 2022 09:52:18 +0000
Message-ID: <205707.c1363798511@nixpkgs.nixlore.dev>
In-Reply-To: <205707@nixpkgs.nixlore.dev>
References: <205707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205707#issuecomment-1363798511
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs of the deprecated `gpu-process-crashed` mention "it isn't always because it's crashed":

> Deprecated: This event is superceded by the child-process-gone event which contains more information about why the child process disappeared. It isn't always because it crashed. The killed boolean can be replaced by checking reason === 'killed' when you switch to that event.

I sent a PR at https://github.com/wireapp/wire-desktop/pull/6267, which uses the recommended event handler, removed the `main.reload()` call, and added more logging of the event details.
