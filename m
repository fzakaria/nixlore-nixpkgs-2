From: "nixypanda" <nixypanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Sun, 31 Mar 2024 17:38:40 +0000
Message-ID: <211321.c2028837186@nixpkgs.nixlore.dev>
In-Reply-To: <211321@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#issuecomment-2028837186
X-GitHub-Login: nixypanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode I am able to start the debugger. 
It prints
```
[DEBUG codelldb] Listening on 127.0.0.1:1234
```
Then I believe waits for more instructions from a client but to test beyond it I will need to look at the debug server protocol which I don't know.

In addition to that I also tried to point it to the debug server from Xcode and it works on the latest release Xcode 15.3

https://github.com/vadimcn/codelldb/discussions/456#discussioncomment-874122
^ This discussion might be helpful. 

The following is pure speculation
It looks like on mac the debugger that codelldb does not work(?) and it has to use the system/xcode debugger(?)
I see that on nixpkgs we have xcode can we add that as dependency and then point to the debugger there(?)
