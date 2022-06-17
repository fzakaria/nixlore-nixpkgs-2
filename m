From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Fri, 17 Jun 2022 16:31:21 +0000
Message-ID: <177962.c1159043162@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1159043162
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericdallo apologies if I misunderstood, but I'm certainly not suggesting dropping LSP support.  I was just saying that I haven't specifically tested it (switching from omnisharp-mode has been on my TODO list for years now).  I just didn't think it would make a difference whether `--lsp` is used or not.

If I run `omnisharp` (from 1.38.2) in the root of our unity 21.3.3 project, it works.

I'm using the 'rider' IDE plugin to generate the project files, since it does some things better than the other ones (e.g. converting csc.rsp back to project options).  On Windows I did this by making a `rider2emacs.exe` shim, and setting it as my external editor in Unity:
```c
#include <unistd.h>
int main(int argc, char *argv[]) {
        char const script[] =
                "exec /usr/bin/emacsclient -n $([[ $1 != -1 ]] && echo +$1) \"$(/usr/bin/cygpath -u \"$2\")\"";
        int x = execl("/bin/sh", "/bin/sh", "-c", script, "rider-hack", argv[3], argv[4], NULL);
        return x;
}
```
On Linux I just use a shell script.  As long as it starts with "rider", unity will use the rider IDE plugin.  I wonder if that's why my projects work in 1.38.2?
