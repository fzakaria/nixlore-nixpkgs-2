From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj5320dw{lpr,cupswrapper}: init at 3.0.1-1
Date: Tue, 19 Oct 2021 16:28:04 +0000
Message-ID: <141813.c946894151@nixpkgs.nixlore.dev>
In-Reply-To: <141813@nixpkgs.nixlore.dev>
References: <141813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141813#issuecomment-946894151
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very soon into the script, there's the line `cat > $INPUT_TEMP`, I piped something random to make it continue (didn't try that before).
I'm getting a weird error: `/opt/brother/Printers/mfcj5320dw/inf/ImagingArea :cannot open file !!`. But that's weird, the path is supposed to be substituted. Here is the script after the substitution by nix:
```
PRINTER="mfcj5320dw"
PRINTER_TMP=$(echo $PRINTER | sed -e 's/ //g' -e 's/-//g')



BR_CFG_PATH=/nix/store/b7300ymi4wzask5wnfprcnhq4rcp1d15-mfcj5320dwlpr-3.0.1-1/opt/brother/Printers/${PRINTER}
BR_LPD_PATH=/nix/store/b7300ymi4wzask5wnfprcnhq4rcp1d15-mfcj5320dwlpr-3.0.1-1/opt/brother/Printers/${PRINTER}


RCFILE="$BRPRINTERRCFILE"
PAPER_INF=$BR_CFG_PATH/inf/paperinfij2
#
#
#
IMAGINGAREA_FILE=$BR_CFG_PATH/inf/ImagingArea

PSCONV=$BR_LPD_PATH/lpd/psconvertij2
BRCONV=$BR_LPD_PATH/lpd/br${PRINTER}filter
if [ "$BRPRINTERRCFILE" = '' ];then
	RCFILE=`eval echo $BR_CFG_PATH/inf/brPRINTERrc | eval sed 's/PRINTER/"$PRINTER_TMP"/'`
	if [ -e /var/tmp/lprng_${PRINTER_TMP}_rcname ];then
	read -r name < /var/tmp/lprng_${PRINTER_TMP}_rcname
	fi

	if [ -z $name ];then
	:
	else
	RCFILE=$name
	fi
fi


INPUT_TEMP=`mktemp /tmp/br_input.XXXXXX`
cat > $INPUT_TEMP

rm -f /var/tmp/lprng_${PRINTER}_rcname

FILE_TYPE=`file $INPUT_TEMP | sed -e 's/^.*:[ ]*//' -e 's/[ ].*//'`

#if [ "$FILE_TYPE" = "PostScript" -o "$FILE_TYPE" = "PDF" ] ; then
	PSCONV_OP="$PAPER_INF $RCFILE $IMAGINGAREA_FILE"
	BRCONV_OP="-pi $PAPER_INF -rc $RCFILE"
#fi

trap '' 2
case "$FILE_TYPE" in      
	"PostScript")
		eval cat $INPUT_TEMP | $PSCONV $PSCONV_OP | $BRCONV $BRCONV_OP
		RET=$?
		;;
	"PDF")
		PS_TEMP=`mktemp /tmp/br_ps.XXXXXX`
		pdf2ps $INPUT_TEMP $PS_TEMP
		eval cat $PS_TEMP | $PSCONV $PSCONV_OP | $BRCONV $BRCONV_OP
		RET=$?
		rm -f $PS_TEMP
		;;
	* )
		A2PS_OP="--output=- -q -1 --no-header --borders no"
		eval cat $INPUT_TEMP | a2ps $A2PS_OP | $PSCONV $PSCONV_OP | $BRCONV $BRCONV_OP
		RET=$?
		;;
esac
trap 2

rm -f $INPUT_TEMP

exit $RET
```
