From: "solardiz" <solardiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Mon, 09 Jan 2023 14:06:36 +0000
Message-ID: <109457.c1375674193@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1375674193
X-GitHub-Login: solardiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how to automatically create `shadow` files in `/etc/tcb/${users}/` directorys. without using intermediate step of converting the file `/etc/shadow` to `/etc/tcb/${users}/shadow` using the `tcb_convert` utility.

It's fine to have the intermediate step - with that, you can treat `tcb_convert` as your tool to create the files. No reason to reimplement functionality that we already have due to `tcb_convert`. Here's how we do it in Owl's `owl-etc` package, where the system normally uses `tcb` right upon installation (due to this logic):
```shell
%triggerin -- shadow-utils
function pause()
{
	echo
	echo "Install will continue in 10 seconds..."
	sleep 10
}

# Determine whether the current /etc/shadow matches the initial version
# as provided by this package.
if [ -e /etc/shadow.rpmnew -o ! -e /etc/shadow ]; then
	SHADOW_INITIAL=no
elif [ "`sha1sum < /etc/shadow`" = "%shadow_initial_sha1  -" ]; then
	SHADOW_INITIAL=yes
else
	SHADOW_INITIAL=no
fi

# New install?
if [ $SHADOW_INITIAL = yes -a ! -e /etc/tcb -a \
    ! -e /etc/nsswitch.conf.rpmnew ]; then
	echo "No existing password shadowing found, will use /etc/tcb."
	/sbin/tcb_convert && rm /etc/shadow
# Updating an install that uses tcb?
elif [ \( $SHADOW_INITIAL = yes -o ! -e /etc/shadow \) -a -d /etc/tcb ]; then
	echo "OK, already using /etc/tcb."
	rm -f /etc/shadow
# Updating an install that uses shadow?
elif [ $SHADOW_INITIAL = no -a -f /etc/shadow -a ! -e /etc/tcb ]; then
	if [ -e /etc/nsswitch.conf.rpmnew ]; then
		cat << EOF
This system appears to be using /etc/shadow.  Conversion to /etc/tcb
is desired, but /etc/nsswitch.conf appears to have been modified locally
preventing automatic conversion.  You'll need to either convert this
system to /etc/tcb manually or knowingly keep it with /etc/shadow
(which is also non-default with a number of other configuration files).
Please refer to tcb_convert(8) for instructions.
EOF
	else
		cat << EOF
This system appears to be using /etc/shadow and will now be converted
to /etc/tcb.

EOF
		if /sbin/tcb_convert; then
			echo "tcb_convert succeeded"
			if [ "`%_sbindir/control passwd`" != restricted ]; then
				echo "Setting passwd(1) file modes for tcb"
				%_sbindir/control passwd tcb
				ls -l %_bindir/passwd
			fi
			rm -f /etc/shadow.rpmnew
			mv -v /etc/shadow /etc/shadow-pre-tcb
			chmod -v go-rwx /etc/shadow*
			cat << EOF

The old shadow file and any its backups have been left around - be sure
to remove them once you're positive the conversion has succeeded.
EOF
		else
			cat << EOF
tcb_convert FAILED

Your system may be in an inconsistent state now, please perform the
conversion to /etc/tcb manually.  See tcb_convert(8) for instructions.
EOF
		fi
	fi
	pause
# Updating a misconfigured install?
elif [ $SHADOW_INITIAL = no -a -e /etc/shadow -a -e /etc/tcb ]; then
	cat << EOF
This system appears to be misconfigured: both /etc/shadow and /etc/tcb
exist.  It may be in an inconsistent state now, please complete the
conversion to /etc/tcb manually.  See tcb_convert(8) for instructions.
EOF
	pause
# Possible other misconfigurations.
else
	cat << EOF
This system's local user authentication appears to be misconfigured.
You might need to convert it to /etc/tcb manually, see tcb_convert(8)
for instructions.
EOF
	pause
fi

rm -f /etc/{passwd,shadow,group}.rpmnew
```
