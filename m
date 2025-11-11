From: "andrewlow" <andrewlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autossh does not work
Date: Tue, 11 Nov 2025 14:13:22 +0000
Message-ID: <260131.c3517116547@nixpkgs.nixlore.dev>
In-Reply-To: <260131@nixpkgs.nixlore.dev>
References: <260131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260131#issuecomment-3517116547
X-GitHub-Login: andrewlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the usage information dumped on the CLI gives the impression that `-M` is optional - referring to the [homepage](https://www.harding.motd.ca/autossh/) linked [README](https://www.harding.motd.ca/autossh/README.txt) it appears that `-M` is not optional?
```
Usage
-----
	autossh -M <port>[:echo_port] [-f] [SSH OPTIONS]
```
I think that while you can NOT use `-M` you must somehow specify the port in some way. The [change log](https://www.harding.motd.ca/autossh/CHANGES.txt) indicates that it is optional.

There is the option to use an environment variable
```
    AUTOSSH_PORT	  - set monitor port. Mostly in case ssh
			    appropriates -M at some time. But because
			    of this possible use, AUTOSSH_PORT overrides
			    the -M flag.
```
Going deeper - (looking at the code)
```
        while ((ch = getopt(argc, argv, OPTION_STRING)) != -1) {
                switch(ch) {
                case 'M':
                        if (!env_port)
                                writep = optarg;
```
If the `-M` option is provided AND we don't have and env_port set by we use the command line option.
```
	if ((s = getenv("AUTOSSH_PORT")) != NULL)
		if (*s != '\0')
			env_port = s;
```Just after all of this option discovery is some code to fail out if we don't have a port set
```
	/*
	 * We must at least have a monitor port and a remote host.
	 */
	if (!writep || argc == optind)
		usage(1);
```
Given this code investigation, I would suggest we close this as "works by design". The usage information while technically accurate, is confusing - the original [README](https://www.harding.motd.ca/autossh/README.txt) is a better usage description. While autossh is useful, it appears to be a single maintainer and fairly inactive (last update in 2019).
