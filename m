From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [22.05] diffoscope build is broken (test failure)
Date: Tue, 05 Jul 2022 16:33:30 +0000
Message-ID: <180254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180254
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
1. `nix-build -A diffoscope` fails. (This only happens on release-22.05, it builds fine on master.)

### Build log
```
tests/comparators/test_xz.py ......                                      [ 97%]
tests/comparators/test_zip.py ................                           [ 99%]
tests/comparators/test_zst.py ...                                        [100%]

=================================== FAILURES ===================================
__________________________ test_compare_non_existing ___________________________

file = <<class 'diffoscope.comparators.missing_file.MissingFile'> /nonexisting>

    @staticmethod
    def dump_pypdf2_metadata(file):
        try:
>           pdf = PyPDF2.PdfFileReader(file.path)

diffoscope/comparators/pdf.py:93:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <PyPDF2._reader.PdfFileReader object at 0x7fff83b04c10>
args = ('/dev/null',), kwargs = {'strict': True}

    def __init__(self, *args, **kwargs):
        warnings.warn(
            "PdfFileReader was renamed to PdfReader. PdfFileReader will be removed",
            PendingDeprecationWarning,
            stacklevel=2,
        )
        if "strict" not in kwargs and len(args) < 2:
            kwargs["strict"] = True  # maintain the default
>       super().__init__(*args, **kwargs)

/nix/store/mbb88f0vhkm4hlndcdpgwca8naa44rsh-python3.9-PyPDF2-1.28.4/lib/python3.9/site-packages/PyPDF2/_reader.py:1871:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <PyPDF2._reader.PdfFileReader object at 0x7fff83b04c10>
stream = <_io.BytesIO object at 0x7fff83a52f90>, strict = True, warndest = None
overwriteWarnings = 'deprecated'

    def __init__(
        self, stream, strict=False, warndest=None, overwriteWarnings="deprecated"
    ):
        if warndest is not None:
            warnings.warn(
                "The `warndest` argument to PdfReader will be removed in PyPDF2 2.0.0.",
                PendingDeprecationWarning,
                stacklevel=2,
            )
        if overwriteWarnings:
            if overwriteWarnings != "deprecated":
                warnings.warn(
                    "The `overwriteWarnings` argument to PdfReader will be removed in PyPDF2 2.0.0.",
                    PendingDeprecationWarning,
                    stacklevel=2,
                )
            # Have to dynamically override the default showwarning since there
            # are no public methods that specify the 'file' parameter
            def _showwarning(
                message, category, filename, lineno, file=warndest, line=None
            ):
                if file is None:
                    file = sys.stderr
                try:
                    # It is possible for sys.stderr to be defined as None, most commonly in the case that the script
                    # is being run vida pythonw.exe on Windows. In this case, just swallow the warning.
                    # See also https://docs.python.org/3/library/sys.html# sys.__stderr__
                    if file is not None:
                        file.write(
                            formatWarning(message, category, filename, lineno, line)
                        )
                except IOError:
                    pass

            warnings.showwarning = _showwarning
        self.strict = strict
        self._flattened_pages = None
        self.resolved_objects = {}
        self.xref_index = 0
        self._page_id2num = None  # map page IndirectRef number to Page Number
        if hasattr(stream, "mode") and "b" not in stream.mode:
            warnings.warn(
                "PdfReader stream/file object is not in binary mode. "
                "It may not be read correctly.",
                PdfReadWarning,
            )
        if _isString(stream):
            with open(stream, "rb") as fileobj:
                stream = BytesIO(b_(fileobj.read()))
>       self.read(stream)

/nix/store/mbb88f0vhkm4hlndcdpgwca8naa44rsh-python3.9-PyPDF2-1.28.4/lib/python3.9/site-packages/PyPDF2/_reader.py:277:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <PyPDF2._reader.PdfFileReader object at 0x7fff83b04c10>
stream = <_io.BytesIO object at 0x7fff83a52f90>

    def read(self, stream):
        # start at the end:
        stream.seek(-1, 2)
        if not stream.tell():
>           raise PdfReadError("Cannot read an empty file")
E           PyPDF2.errors.PdfReadError: Cannot read an empty file

/nix/store/mbb88f0vhkm4hlndcdpgwca8naa44rsh-python3.9-PyPDF2-1.28.4/lib/python3.9/site-packages/PyPDF2/_reader.py:1316: PdfReadError

During handling of the above exception, another exception occurred:

monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7fff83b049d0>
pdf1 = <<class 'abc.PdfFile'> /build/diffoscope-213/tests/data/test1.pdf>

    @skip_unless_tools_exist("pdftotext")
    def test_compare_non_existing(monkeypatch, pdf1):
>       assert_non_existing(monkeypatch, pdf1, has_null_source=False)

tests/comparators/test_pdf.py:64:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/utils/nonexisting.py:31: in assert_non_existing
    difference = fixture.compare(MissingFile("/nonexisting", fixture))
diffoscope/comparators/utils/file.py:513: in compare
    difference = self._compare_using_details(other, source)
diffoscope/comparators/utils/file.py:414: in _compare_using_details
    details.extend(self.compare_details(other, source))
diffoscope/comparators/pdf.py:61: in compare_details
    self.dump_pypdf2_metadata(other),
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

file = <<class 'diffoscope.comparators.missing_file.MissingFile'> /nonexisting>

    @staticmethod
    def dump_pypdf2_metadata(file):
        try:
            pdf = PyPDF2.PdfFileReader(file.path)
            document_info = pdf.getDocumentInfo()
>       except PyPDF2.utils.PdfReadError as e:
E       AttributeError: module 'PyPDF2' has no attribute 'utils'

diffoscope/comparators/pdf.py:95: AttributeError
----------------------------- Captured stderr call -----------------------------
PendingDeprecationWarning: The `getDocumentInfo` method of PdfReader will be replaced by the `metadata` attribute in PyPDF2 2.0.0. You can switch to the metadata attribute already. [pdf.py:94]
PendingDeprecationWarning: PdfFileReader was renamed to PdfReader. PdfFileReader will be removed [pdf.py:93]
=============================== warnings summary ===============================
tests/comparators/test_pdf.py::test_no_differences
tests/comparators/test_pdf.py::test_differences_found_with_weird_encoding
tests/comparators/test_pdf.py::test_text_diff
tests/comparators/test_pdf.py::test_compare_non_existing
tests/comparators/test_pdf.py::test_metadata
tests/comparators/test_pdf.py::test_annotations
  /build/diffoscope-213/diffoscope/comparators/pdf.py:93: PendingDeprecationWarning: PdfFileReader was renamed to PdfReader. PdfFileReader will be removed
    pdf = PyPDF2.PdfFileReader(file.path)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/comparators/test_pdf.py::test_compare_non_existing - AttributeEr...
= 1 failed, 664 passed, 25 skipped, 9 deselected, 6 warnings in 285.28s (0:04:45) =
error: build of '/nix/store/k7w4glmv1pcfvsrxdnx1s69s926i5q9c-diffoscope-213.drv' on 'ssh://nix-remote-build@bforsman.name' failed: builder for '/nix/store/k7w4glmv1pcfvsrxdnx1s69s926i5q9c-diffoscope-213.drv' failed with exit code 1;
       last 10 log lines:
       > tests/comparators/test_pdf.py::test_compare_non_existing
       > tests/comparators/test_pdf.py::test_metadata
       > tests/comparators/test_pdf.py::test_annotations
       >   /build/diffoscope-213/diffoscope/comparators/pdf.py:93: PendingDeprecationWarning: PdfFileReader was renamed to PdfReader. PdfFileReader will be removed
       >     pdf = PyPDF2.PdfFileReader(file.path)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/comparators/test_pdf.py::test_compare_non_existing - AttributeEr...
       > = 1 failed, 664 passed, 25 skipped, 9 deselected, 6 warnings in 285.28s (0:04:45) =
       For full logs, run 'nix log /nix/store/k7w4glmv1pcfvsrxdnx1s69s926i5q9c-diffoscope-213.drv'.
error: builder for '/nix/store/k7w4glmv1pcfvsrxdnx1s69s926i5q9c-diffoscope-213.drv' failed with exit code 1;
       last 10 log lines:
       > tests/comparators/test_pdf.py::test_compare_non_existing
       > tests/comparators/test_pdf.py::test_metadata
       > tests/comparators/test_pdf.py::test_annotations
       >   /build/diffoscope-213/diffoscope/comparators/pdf.py:93: PendingDeprecationWarning: PdfFileReader was renamed to PdfReader. PdfFileReader will be removed
       >     pdf = PyPDF2.PdfFileReader(file.path)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/comparators/test_pdf.py::test_compare_non_existing - AttributeEr...
       > = 1 failed, 664 passed, 25 skipped, 9 deselected, 6 warnings in 285.28s (0:04:45) =
       For full logs, run 'nix log /nix/store/k7w4glmv1pcfvsrxdnx1s69s926i5q9c-diffoscope-213.drv'.
```
### Additional context
It was broken by https://github.com/nixos/nixpkgs/commit/80554b6ab7999095d9fae73fa952694c8e972cff. (CC @dotlambda).

### Notify maintainers
@dezgeg @Ma27 @danielfullmer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180254
