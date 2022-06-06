From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Mon, 06 Jun 2022 15:39:57 +0000
Message-ID: <175510.rc890281855@nixpkgs.nixlore.dev>
In-Reply-To: <175510.patch.cd153e484700@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev> <175510.patch.cd153e484700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#discussion_r890281855
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch b/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/project.py
> ++++ b/project.py
> +@@ -248,7 +248,7 @@ del find_qt
> +         dbus_lib_dirs = []
> +         dbus_libs = []
> +
> +-        args = ['pkg-config', '--cflags-only-I', '--libs dbus-1']
> ++        args = ['pkg-config', '--cflags-only-I', '--libs', 'dbus-1', 'dbus-python']

edit: sorry i missed the `dbus-python`

this has no effect, as `args` is simply joined to a string, then then passed to popen
```py
# sip-6.6.1/sipbuild/project.py

    def read_command_pipe(self, args, *, and_stderr=False, fatal=True):
        """ A generator for each line of a pipe from a command's stdout. """

        cmd = ' '.join(args)

        if self.verbose:
            print(cmd, flush=True)

        stderr = subprocess.STDOUT if and_stderr else subprocess.PIPE

        with subprocess.Popen(cmd, shell=True, stdin=subprocess.PIPE,
```
