From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sat, 03 Sep 2022 22:40:28 +0000
Message-ID: <189635.c1236208662@nixpkgs.nixlore.dev>
In-Reply-To: <189635@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#issuecomment-1236208662
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse If you do have some time, I would be interested into knowing if you could install Dolibarr and the `conf.php`, I'm getting errors (the NixOS test reproduce it) of the following form:
```
<!DOCTYPE HTML>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="generator" content="Dolibarr installer">
<link rel="stylesheet" type="text/css" href="default.css">
<!-- Includes CSS for JQuery -->
<link rel="stylesheet" type="text/css" href="../includes/jquery/css/base/jquery-ui.min.css" />
<!-- Includes JS for JQuery -->
<script type="text/javascript" src="../includes/jquery/js/jquery.min.js"></script>
<script type="text/javascript" src="../includes/jquery/js/jquery-ui.min.js"></script>
<title>Dolibarr install or upgrade</title>
</head>
<body>
<div class="divlogoinstall" style="text-align:center"><img class="imglogoinstall" src="../theme/dolibarr_logo.svg" alt="Dolibarr logo" width="300px"><br>15.0.3</div><br><span class="titre">Dolibarr install or upgrade - Configuration file</span>
<form name="forminstall" style="width: 100%" action="step1.php" method="POST">
<input type="hidden" name="testpost" value="ok">
<input type="hidden" name="action" value="set">
<table class="main" width="100%"><tr><td>
<table class="main-inside-bis" width="100%"><tr><td>
Configuration file <b>/var/lib/dolibarr/conf.php</b> is not writable. Check permissions. For first install, your web server must be able to write into this file during configuration process ("chmod 666" for example on a Unix like OS).</td></tr></table>
</td></tr></table>
<!-- pFooter -->
<input type="hidden" name="selectlang" value="auto"></form>

<!-- Start of log output
2022-09-03 22:37:45 DEBUG - fileconf: entering fileconf.php page<br>
2022-09-03 22:37:45 WARN fileconf: config file is not writable<br>
2022-09-03 22:37:45 DEBUG - fileconf: end<br>
End of log output -->

</body>
</html>
```
My understanding though is that php-fpm is supposed to have the rights to edit the state directory, therefore, creating the configuration file, but I have no clue about what is going on, is it inheriting the rights from NGINX or something?
