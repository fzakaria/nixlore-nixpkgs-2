From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] resholve: 0.6.0 -> 0.6.6, add resholveScript* fns
Date: Sat, 25 Sep 2021 16:04:33 +0000
Message-ID: <139253.c927142005@nixpkgs.nixlore.dev>
In-Reply-To: <139253@nixpkgs.nixlore.dev>
References: <139253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139253#issuecomment-927142005
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your answers!

For other people who are following, here is a link to the man page https://github.com/abathur/resholve/blob/master/resholve.1.txt

The relevant section for `--keep` says
```
    −−keep ’directives’ | RESHOLVE_KEEP=’directives’
         Ignore (omit errors for) some things it isn’t safe to fix/ignore by
         default. Directive forms:

         outer_command:inner_command[;inner_command]...
            ignore inner_command(s) in the arguments to outer_command

         $variable (Note: $ may need escaping)
            ignore $variable or ${variable} used as all or part of a first
            word (command)

            Such as: ‘$GIT status‘ or ‘$BUSYBOX/ls‘

         absolute_path
            ignore a specific absolute_path

         ~/path
            ignore a specific home‐relative_path

         Ex: −−keep ’which:git;ls source:$HOME $LS:exa /etc/bashrc ~/.bashrc’
```

reading that I'm guessing that the line
`"$LS" = [ "exa" ];` means ignore the error for the variable `$LS` that part is clear. reading from the doc, perhaps the second part means that you ignore it when it's used like `$LS exa` ? This is the part that doesn't make sense, I couldn't figure out why you would write such a command.

then the
`"." = [ "$HOME" ];` would mean ignore the `.` path relative to `$HOME` ? (not sure about this one). It is one of the two paths possibilities, however not sure which one.

(btw if you ever need a darwin test, I'm happy to help).
