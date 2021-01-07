From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Thu, 07 Jan 2021 11:44:07 +0000
Message-ID: <108590.c756066805@nixpkgs.nixlore.dev>
In-Reply-To: <108590@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#issuecomment-756066805
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand it correctly this should make the update process easier but does not actually change any packages?

Yes.

We hesitate to update apple_sdk is mainly because we make up a header-only `Libsystem`, which is required for bootstrap. But for many other apple packages in _apple-source-releases_, there are few packages depending on them individual, and could be updated without a mass impact. For example, `network_cmds` is marked as insecure because of `openssl-1.0.2u` since 2019, we could keep it up-to-date instead of sticking to `osx-10.11.6`.

My plan is to take down those light-depended packages one by one, the PR could make it easier.
