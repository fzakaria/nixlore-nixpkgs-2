From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.accerciser: 3.36.1 -> 3.36.2
Date: Thu, 09 Jul 2020 20:04:09 +0000
Message-ID: <92742.c656324340@nixpkgs.nixlore.dev>
In-Reply-To: <92742@nixpkgs.nixlore.dev>
References: <92742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92742#issuecomment-656324340
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 92742"` and I can see a couple of issues.


1. Warning when starting from terminal:

```
(.accerciser-wrapped:24913): Wnck-WARNING **: 21:59:45.656: libwnck is designed to work in X11 only, no valid display found

```

2. The program opens with a module error:
```
io.UnsupportedOperation: fileno
Traceback (most recent call last):
  File "/nix/store/wgvbjz4zzdnk1sghqzdh3pifjc03iynl-accerciser-3.36.2/lib/python3.8/site-packages/accerciser/plugin/plugin_manager.py", line 192, in _enablePlugin
    plugin_instance.init()
  File "/nix/store/wgvbjz4zzdnk1sghqzdh3pifjc03iynl-accerciser-3.36.2/share/accerciser/plugins/console.py", line 42, in init
    self.ipython_view = ipython_view.IPythonView()
  File "/nix/store/wgvbjz4zzdnk1sghqzdh3pifjc03iynl-accerciser-3.36.2/share/accerciser/plugins/ipython_view.py", line 587, in __init__
    IterableIPShell.__init__(self, cout=self.cout, cerr=self.cout,
  File "/nix/store/wgvbjz4zzdnk1sghqzdh3pifjc03iynl-accerciser-3.36.2/share/accerciser/plugins/ipython_view.py", line 111, in __init__
    self.IP = IPython.terminal.embed.InteractiveShellEmbed.instance(\
  File "/nix/store/q7pcs8cx7vrn9cc45qglnxq1hw0v8ic5-python3.8-traitlets-4.3.3/lib/python3.8/site-packages/traitlets/config/configurable.py", line 412, in instance
    inst = cls(*args, **kwargs)
  File "/nix/store/q05pln6d210hzgc6x8ycjx3cc55h4rnm-python3.8-ipython-7.15.0/lib/python3.8/site-packages/IPython/terminal/embed.py", line 159, in __init__
    super(InteractiveShellEmbed,self).__init__(**kw)
  File "/nix/store/q05pln6d210hzgc6x8ycjx3cc55h4rnm-python3.8-ipython-7.15.0/lib/python3.8/site-packages/IPython/terminal/interactiveshell.py", line 525, in __init__
    self.init_prompt_toolkit_cli()
  File "/nix/store/q05pln6d210hzgc6x8ycjx3cc55h4rnm-python3.8-ipython-7.15.0/lib/python3.8/site-packages/IPython/terminal/interactiveshell.py", line 318, in init_prompt_toolkit_cli
    self.pt_app = PromptSession(
  File "/nix/store/87v1fnfbmr86mqw0mf5xi77i7p9m15wq-python3.8-prompt_toolkit-3.0.5/lib/python3.8/site-packages/prompt_toolkit/shortcuts/prompt.py", line 458, in __init__
    self.app = self._create_application(editing_mode, erase_when_done)
  File "/nix/store/87v1fnfbmr86mqw0mf5xi77i7p9m15wq-python3.8-prompt_toolkit-3.0.5/lib/python3.8/site-packages/prompt_toolkit/shortcuts/prompt.py", line 701, in _create_application
    application: Application[_T] = Application(
  File "/nix/store/87v1fnfbmr86mqw0mf5xi77i7p9m15wq-python3.8-prompt_toolkit-3.0.5/lib/python3.8/site-packages/prompt_toolkit/application/application.py", line 266, in __init__
    self.output = output or session.output
  File "/nix/store/87v1fnfbmr86mqw0mf5xi77i7p9m15wq-python3.8-prompt_toolkit-3.0.5/lib/python3.8/site-packages/prompt_toolkit/application/current.py", line 65, in output
    self._output = create_output()
  File "/nix/store/87v1fnfbmr86mqw0mf5xi77i7p9m15wq-python3.8-prompt_toolkit-3.0.5/lib/python3.8/site-packages/prompt_toolkit/output/defaults.py", line 62, in create_output
    return Vt100_Output.from_pty(stdout, term=get_term_environment_variable())
  File "/nix/store/87v1fnfbmr86mqw0mf5xi77i7p9m15wq-python3.8-prompt_toolkit-3.0.5/lib/python3.8/site-packages/prompt_toolkit/output/vt100.py", line 449, in from_pty
    fd = stdout.fileno()
io.UnsupportedOperation: fileno

```

3. It suffers the same as brasero from a missing thumbnail icon when Alt-Tab'ing (see https://github.com/NixOS/nixpkgs/issues/92585)
