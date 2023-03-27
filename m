From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Mon, 27 Mar 2023 17:56:54 +0000
Message-ID: <207758.c1485582850@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1485582850
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about keeping the flushRulesets option and disable .tables options when it's true?

Hrm this means any module we have that uses .tables is automatically turning off flushRuleset, which may not be what users want. Another idea is to disable it if no user extraRules are set. (This is only affecting the option default value, so users can change it anyways)
